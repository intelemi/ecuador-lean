# Fase 7C — Gobierno Completo del Ecuador: Pilares `Estado/`, `Finanzas/` y `Operacion/` + Piloto Santo Domingo (`intelemi/ecuador-lean`)

- **Fecha de corte:** `2026-12-15`
- **Versión de desarrollo:** `0.1.0-dev` (sin tag ni release hasta el cierre de Fase 7D → `v0.1.0`)
- **Arquitectura estricta:** especificaciones formales, tipos e invariantes en **Lean 4.36.0** (sin Mathlib, `0` pruebas pendientes, `0` postulados externos, `0` evaluación nativa externa) y **Z3 5.5.0**; datasets operativos masivos y snapshots oficiales bitemporales siempre fuera de `.lean`, en `datos/{estado,finanzas,operacion}/` con manifiesto SHA-256 (`datos/manifiesto_datos.json`) y certificación **`0 PII` / `0` cédulas módulo-10 / `0` RUCs de persona natural / `0` rastros comerciales**.

---

## 1. Resumen Ejecutivo de Cobertura y Verificación

| Pilar | Módulos Lean 4.36.0 | Datasets reales en `datos/` (SHA-256) | Hallazgos certificados (Lean 4 + Z3) |
| --- | --- | --- | --- |
| **Pilar 2 — `Estado/`** | `LeyesEc.Estado.GrafoEstatal`, `LeyesEc.Estado.PilotoSantoDomingo` | `catalogo_sector_publico.json` (`3.140` entidades MEF eSIGEF + `557` API GOB.EC), `dpa_inec.json` (`24` provincias, `223` cantones, `1.051` parroquias), `piloto_santo_domingo.json` (`52` entidades activas, `8` EPs GAD) | `G7C_01` (`P1-alto`) |
| **Pilar 3 — `Finanzas/`** | `LeyesEc.Finanzas.Presupuesto`, `LeyesEc.Finanzas.ContratacionSERCOP` | `pge_mef_snapshot.json` (Proformas 2026/2027 + Deuda julio 2026), `cootad_met_snapshot.json` (`USD 3.857,34 M` oct. 2026), `sercop_pie_umbrales_losncp.json` (PIE 2025/2026), `sercop_ocds_muestra_nacional.json` (`124.584` procesos 2026, `USD 5.023,61 M`), `sercop_ocds_santo_domingo.json` (`1.694` procesos, `48` entidades, `USD 40,03 M`) | `G7C_02` (`P0-critico`), `G7C_03` (`P1-alto`), `G7C_04` (`P1-alto`) |
| **Pilar 4 — `Operacion/`** | `LeyesEc.Operacion.TransparenciaLOSEP`, `LeyesEc.Operacion.Ciudadania` | `escala_salarial_mdt.json` (10 grados NJS MDT-2024-039 + 20 grados LOSEP), `lotaip_santo_domingo.json` (`EP-CONST` `128` plazas + diagnóstico `4` entidades piloto), `lotaip_entidades_nacionales.json` (`MEF`/`MINTEL`/`MIDENA` `3.910` plazas anonimizadas), `parametros_ciudadania.json` (SRI 2025/2026, IESS, CNE `151` escaños) | `G7C_05` (`P1-alto`), `G7C_06` (`P1-alto`), `G7C_07` (`P2-medio`) |

- **Hallazgos de Gobierno Completo Fase 7C:** **`+7` hallazgos certificados** (`1 P0`, `5 P1`, `1 P2`; `0` duplicados frente a los `192` hallazgos normativos de Fases 1–7B; `0` falsos positivos; `0` PII) → acumulado global **`199` hallazgos** (`192` en `pilar:normativa` + `1` en `pilar:estado` + `3` en `pilar:finanzas` + `3` en `pilar:operacion`).
- **Higiene de datos certificada (`scripts/verificar_datos_gobierno.py`):** `12` snapshots JSON (`8.058.963` bytes, verificados por SHA-256), `0` cédulas ecuatorianas módulo-10, `0` RUCs de personas naturales, `0` correos personales, `0` claves PII, `0` rastros comerciales y `0` rutas internas.

---

## 2. Pilar 2 — `Estado/` (Grafo Bitemporal de 7 Relaciones + Piloto Santo Domingo)

### 2.1. Motor `LeyesEc.Estado.GrafoEstatal`
Modela en Lean 4.36.0 las 7 relaciones institucionales bitemporales (`adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion`, `sucesion`) con `fuenteNormativa` explícita y `IntervaloBitemporal`, demostrando:
- **Principio de legalidad (Art. 226 CRE):** toda atribución sin base legal activa es inválida (`grafo_estatal_legalidad_art226_exige_base_legal`).
- **Exclusividad territorial (Arts. 261, 263 y 264 CRE):** detectores formales de duplicidades funcionales (`detectarDuplicidadFuncional`), vacíos de competencia (`detectarVacioCompetencia`), invasiones entre Ministerios, Empresas Públicas y GADs (`evaluarChoqueAtribucion`) y cadenas de delegación inválidas (`cadenaDelegacionValida`, aplicando *delegatus non potest delegare* salvo autorización expresa y prohibición de ciclos/extintas).
- **Límites LOEP (Art. 315 CRE):** prueba universal en kernel de que ninguna Empresa Pública de GAD puede reclamar exclusividad competencial originaria (`grafo_estatal_empresa_publica_no_puede_reclamar_exclusividad`).

### 2.2. Piloto Vertical Completo de Santo Domingo (`LeyesEc.Estado.PilotoSantoDomingo`)
Cubre las `52` entidades activas en la Provincia `23` (`2301` Santo Domingo y `2302` La Concordia: 1 GAD Provincial, 8 GADs Municipales/adscritas, 11 GADs Parroquiales + CONAGOPARE, 8 EPs de GAD y 24 desconcentraciones nacionales) en los **3 dominios operativos verificables**:
1. **Uso y gestión del suelo (Art. 264 nums. 1–2 CRE / LOOTUGS):** exclusividad estricta municipal (`GAD Municipal Santo Domingo` en `2301`, `GAD Municipal La Concordia` en `2302`); invalidez de habilitaciones emitidas por Prefectura, MIDUVI o EP.
2. **Vialidad (Arts. 261 num. 10, 263 num. 2, 264 num. 3 CRE):** partición disjunta y exhaustiva entre red vial estatal (`MIT` ex-MTOP), vialidad provincial rural (`GAD Provincial SD` + `EP Santo Domingo Construye`) y vialidad urbana (`GAD Municipal SD` + `EP-CONST`).
3. **Servicios públicos (Art. 264 nums. 4 y 6 CRE / Art. 301 CRE / LOEP):** delegación operativa válida a `EPMAPA-SD` (agua potable y saneamiento) y `EPMT-SD` (tránsito y transporte), con reserva indelegable de ordenanzas/tasas al Concejo Municipal y prohibición universal de creación de impuestos.

### 2.3. Hallazgo certificado `G7C_01` (`pilar:estado`, `P1-alto`)
- **Inconsistencia registral MEF eSIGEF vs. INEC DPA en 6 entidades de La Concordia:** el Catálogo de Instituciones MEF al `2026-08-31` mantiene codificados en provincia `08` / cantón `0808` (Esmeraldas) al GAD Municipal de La Concordia (`122-795-0`), Concejo Cantonal de Protección de Derechos (`122-795-1`), Cuerpo de Bomberos (`122-795-33`) y las 3 Juntas Parroquiales Rurales (`La Villegas 123-998-977`, `Plan Piloto 123-998-978`, `Monterrey 123-998-979`), pese a pertenecer legalmente a Santo Domingo de los Tsáchilas (`23/2302` en INEC DPA 2026) desde la Ley Reformatoria de 2013. Además, 4 de esas 6 entidades ya registran RUC `2360...` de Santo Domingo.

---

## 3. Pilar 3 — `Finanzas/` (Presupuesto MEF/COPLAFIP/COOTAD + Contratación SERCOP OCDS)

### 3.1. Presupuesto y Reglas Fiscales (`LeyesEc.Finanzas.Presupuesto`)
Formalizado en aritmética entera exacta en centavos y puntos básicos (`10000 = 100 %`):
- **Regla de Oro Constitucional (Art. 286 CRE / COPLAFIP Art. 177-innum-2; ex-Art. 81 derogado en 2020):** exige `ingresosPermanentes ≥ egresosPermanentes` salvo excepciones tasadas y justificadas de salud, educación o justicia.
- **Techo de Deuda Pública (COPLAFIP Art. 177-innum-3 —ex-Art. 124 derogado en 2020— y DT 26.ª):** techo estructural permanente `40 % PIB` (desde 2032), meta convergencia `45 % PIB` (hasta 2030) y techo transitorio histórico `57 % PIB` (vigente hasta 2025).
- **Pisos Sociales Constitucionales:** DT 22.ª Salud (`≥ 4 % PIB`) y DT 18.ª Educación (`≥ 6 % PIB`).
- **Modelo de Equidad Territorial (COOTAD Arts. 192–198 + Art. 271 CRE):** prueba universal de que la masa MET (`21 % IP + 10 % INP`) domina siempre el piso constitucional Art. 271 (`15 % IP + 5 % INP`), reparto teórico legal `27 % / 67 % / 6 %` (`USD 1.041,48 M` / `USD 2.584,42 M` / `USD 231,44 M` sobre `USD 3.857,34 M`, frente al cuadro publicado por MEF en oct. 2026 con variación de `+USD 0,86 M` en Municipios y `-USD 0,86 M` en Parroquias), y estructura `Monto A + Monto B` con los 7 criterios del Art. 194 COOTAD en división exacta única sin doble truncamiento.

### 3.2. Contratación Pública Verificable (`LeyesEc.Finanzas.ContratacionSERCOP`)
- **Bitemporalidad de umbrales LOSNCP:** modela tanto el **régimen vigente post-reforma integral (`R.O. 140 4S`, `07-10-2025`, Arts. 47, 48 y 50)** con techo fijo de ínfima cuantía `USD 10.000,00`, como el **régimen histórico por coeficientes PIE** con redondeo exacto mitad-arriba al centavo (verificados para PIE 2025 `USD 36.063.017.083,08` → ínfima `USD 7.212,60` y PIE 2026 `USD 46.255.572.824,33` → ínfima `USD 9.251,11`, menor BS `USD 92.511,15`, cotización BS `USD 693.833,59`, menor obras `USD 323.789,01`, cotización obras `USD 1.387.667,18`), incluyendo ínfima cuantía en obras y teorema universal de monotonicidad estricta.
- **Prohibición de subdivisión / fraccionamiento (Disposición General Tercera y Art. 50 LOSNCP)** robusta ante grupos mixtos y **topes de contratos complementarios (Art. 101 LOSNCP vigente: `8 %` complementarios, `15 %` consultoría o combinado obras; `35 %` histórico pre-2017)** + verificadores de trazabilidad OCDS y competencia en Subasta Inversa Electrónica.
- **Auditoría empírica SERCOP OCDS 2026:** `124.584` procesos nacionales (`USD 5.023,61 M`) y `1.694` procesos de `48` entidades de Santo Domingo (`USD 40,03 M`), con `0` alertas falsas de agrupación en Santo Domingo (tras separar por ejercicio fiscal y excluir SIE/Licitación/Catálogo) y reportando OCIDs verificables de brechas objetivas sin acusaciones penales ni PII.

### 3.3. Hallazgos certificados `G7C_02`–`G7C_04` (`pilar:finanzas`)
- **`G7C_02` (`P0-critico`):** Incumplimiento de la regla fiscal permanente estricta (Art. 286 CRE / COPLAFIP Art. 177-innum-2) en Proforma PGE 2026 (`IP USD 21.679,91 M` vs. `GP USD 23.482,20 M`, déficit `-USD 1.802,29 M`) y Proforma PGE 2027 (`-USD 1.033,17 M`). Verificado `UNSAT` en Z3 y demostrado en Lean 4.
- **`G7C_03` (`P1-alto`):** Deuda SPNF+SS a julio 2026 (`USD 67.807,25 M / PIB USD 136.017,06 M = 49,852 % PIB`) excede en `+9,852 pp` el techo permanente del `40 %` (COPLAFIP Art. 177-innum-3) y en `+4,852 pp` la meta de convergencia 2030 (`45 %`, DT 26.ª; el tramo `57 %` rigió hasta 2025); adicionalmente, Educación 2026 (`5,271 % PIB`) incumple la meta constitucional DT 18 CRE (`6,000 % PIB`), mientras Salud (`4,044 % PIB`) cumple DT 22 (`4,000 % PIB`).
- **`G7C_04` (`P1-alto`):** Vacío estructural de trazabilidad en SERCOP OCDS 2026 (`0` procesos de Ínfima Cuantía publicados en el bulk OCDS; `0` contratos con `contracts[].amendments` poblado frente a `244` menciones de contratos complementarios Art. 101 LOSNCP) y `16,10 %` de Subastas Inversas Electrónicas nacionales (`2.246/13.952`) y `10,86 %` en Santo Domingo (`19/175`, p. ej. `ocds-5wno2w-SIE-EPMT-SD-2026-03-479584`, `ocds-5wno2w-SIE-GADPSDT-2025-003-20900`, `ocds-5wno2w-SIE-GADMSD-2026-010-19455`) adjudicadas con oferente único.

---

## 4. Pilar 4 — `Operacion/` (Transparencia LOTAIP, Escalas LOSEP y Sistemas Ciudadanos)

### 4.1. Transparencia LOTAIP y Techos LOSEP (`LeyesEc.Operacion.TransparenciaLOSEP`)
- Formaliza la matriz mensual obligatoria **Art. 19 LOTAIP 2023** (7 rubros troncales; ex-Art. 7 LOTAIP 2004 derogada) con garantía formal en kernel de rechazo automático si `contienePII = true` (`lotaip_rechaza_siempre_matriz_con_pii`) o si existen enlaces rotos HTTP 404.
- Formaliza las escalas completas **MDT-2024-039** (10 grados NJS: `USD 2.115,00` a `USD 5.072,00`) y **20 grados LOSEP** (`USD 527,00` a `USD 3.542,00`), probando monotonicidad estricta y respeto a la prohibición de la Disposición General Séptima LOSEP (RMU estrictamente inferior `< USD 5.072,00` para todo servidor distinto del Presidente).
- Verificación empírica sobre **`4.038` plazas reales anonimizadas** (`MEF 422`, `MINTEL 209`, `MIDENA 3.279`, `EP-CONST Santo Domingo 128`): `100,0 %` (`4.038/4.038`) respetan el techo presidencial absoluto.

### 4.2. Motores Ciudadanos Calculables (`LeyesEc.Operacion.Ciudadania`)
- **IESS:** tasas personal/patronal (`9,45 % + 11,15 %` privado, `11,45 % + 9,15 %` público, `17,60 %` voluntario), fondo de reserva (`8,33 %` desde mes 13), elegibilidad de jubilación ordinaria por vejez (Arts. 185 y 188 LSS + Res. C.D. 100/554) y los `36` coeficientes exactos (`5..40` años: `0,4375..1,0000`, con salto discreto `+0,1375` al año 40).
- **SRI:** tabla progresiva IR Personas Naturales 2026 (`Res. NAC-DGERCGC25-00000043` en centavos exactos, fracción exenta `USD 12.208,00`, tarifa máxima `37 %`), rebaja por gastos personales según cargas familiares (**Art. 10-innum-2 LRTI** vigente: `7..20` CFB × `18 %`) y tarifas societarias Art. 37 LRTI (`25 %` / `28 %` / `22 %`).
- **CNE:** motores exactos de asignación proporcional **D'Hondt** (divisores `1, 2, 3, ...`, **vigente en Art. 164 desde reforma `24-07-2025`, R.O. 2S 88**) vs. **Webster** (divisores impares `1, 3, 5, ...`, aplicado en 2020–jul. 2025 incluyendo elecciones febrero 2025) con **teorema universal de conservación exacta de escaños** probado por inducción en Lean 4, validados contra `LeyesEc.Fase7B.NivelA.CodigoDemocracia` (`151` escaños CNE 2025 vs. `149` CRE Art. 118 literal; `4` escaños en Santo Domingo).
- **LOEP:** validación formal de acto de creación legal (Art. 5 LOEP incl. escritura pública conjunta), control CGE (Art. 47), prohibición tributaria y límite remunerativo `< USD 5.072,00`.

### 4.3. Hallazgos certificados `G7C_05`–`G7C_07` (`pilar:operacion`)
- **`G7C_05` (`P1-alto`):** En `EP-CONST` (Piloto Santo Domingo), el cargo de Gerente General (`NJS5`) registra RMU de `USD 3.418,00`, excediendo en `+USD 171,00 (+5,27 %)` el grado NJS 5 (`USD 3.247,00`) del Acuerdo MDT-2024-039 (cumplido uniformemente en MEF, MINTEL y MIDENA); adicionalmente el cargo `NJS3` Director de Construcciones registra `USD 2.368,00` (`-USD 50,00` bajo su grado).
- **`G7C_06` (`P1-alto`):** Ruptura sistémica de trazabilidad LOTAIP 2024–2026: `420+` enlaces locales HTTP 404 en `EPMAPA-SD` y pérdida de matrices abiertas locales en entidades del piloto Santo Domingo y ministerios tras la migración al PNT (`https://transparencia.dpe.gob.ec/`, inaccesible).
- **`G7C_07` (`P2-medio`):** Discrepancia aritmética verificada en el portal oficial de la Asamblea Nacional (`https://www.asambleanacional.gob.ec/es/pleno-asambleistas`): publica `68` mujeres (`43,71 %`) y `83` hombres (`56,29 %`) sobre `151` asambleístas, cuando la razón exacta es `45,03 %` y `54,97 %` (`43,71 %` corresponde a `66/151`).
