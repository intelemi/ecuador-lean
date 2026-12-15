# Leyes del Ecuador — Corpus Abierto y Verificación Formal (Lean 4 + Z3)

Monorepo abierto y gratuito mantenido por **Intelemi** como bien público digital para la ciudadanía, juristas, academia y comunidad técnica del Ecuador. Consolida en un solo repositorio la legislación vigente estructurada, sus reglamentos generales, la auditoría formal de **187 hallazgos normativos** y sus pruebas matemáticas verificadas por máquina en **Lean 4.36.0** y **Z3**.

> **Aviso legal importante:** Este repositorio tiene fines exclusivamente informativos, académicos, cívicos y de verificación técnica. No constituye asesoría jurídica ni sustituye la publicación oficial. **La única fuente jurídicamente vinculante en la República del Ecuador es el Registro Oficial** (https://www.registroficial.gob.ec/).

## Cifras certificadas (corte 2026-12-15)

| Dimensión | Total certificado | Detalle |
| --- | ---: | --- |
| Leyes vigentes (`leyes/`, `corpus/`) | **420** | `31.380` unidades normativas en Markdown + JSONL con SHA-256 (Constitución **100 % formalizada: 507/507 unidades**) |
| Reglamentos generales vigentes (`reglamentos/`) | **16** | `3.459` unidades normativas en capa separada |
| Pirámide Art. 425 e Instituciones Art. 225 | **197** | `98` instituciones activas (5 Funciones, Autónomos, GADs incl. Santo Domingo, Empresas Públicas) + `99` extintas/subrogadas (`188` relaciones) |
| Hallazgos normativos certificados (Issues) | **189** | `187` Fase 1–6D + `2` Fase 7A (`CN7_01`, `IN7_01`), `0` falsos positivos, `0` duplicados, `294` descartes documentados |
| Contraste contra fuentes oficiales limpias (línea base 1–6D) | **64 / 187** | `21` primarios R.O./Asamblea/CCE (`verificado-ro`) + `43` estatales limpios (`verificado-estatal`); `123` pendientes de cotejo primario (`requiere-cotejo-ro`); `CN7_01`/`IN7_01` añadidos en Fase 7A |
| Teoremas formales Lean 4.36.0 (sin Mathlib) | **4.546** | `4.477` Fases 1–6 + `69` Fase 7A (`0 sorry`, `0 axiom` personalizados, `0 native_decide`) |
| Pruebas sembradas negativas en kernel Lean 4 | **401** | `388` Fases 1–6 + `13` Fase 7A rechazadas determinísticamente por el kernel |
| Registro Canónico y Manifiesto Oficial (`fuentes/`) | **28 + 187** | `28` orígenes oficiales Peldaños `1`–`8` (incl. Santo Domingo cantonal y provincial) + `187` documentos oficiales en `manifiesto_oficial.json` |

## Distribución de los hallazgos por prioridad (`P0`–`P3`)

Los **187 hallazgos de la línea base Fases 1–6D** más los **2 hallazgos de Fase 7A** (`CN7_01` `P0-critico`, `IN7_01` `P1-alto` → **189 totales**) se publican como **Issues abiertos** con etiquetas de prioridad, tipo, área jurídica y estado de verificación frente al Registro Oficial (tabla de línea base Fases 1–6D):

| Prioridad | Etiqueta | Cantidad | Criterio |
| --- | --- | ---: | --- |
| Crítica | `P0-critico` | **26** | Contradicciones directas con la Constitución, rebotes de sentencias de la Corte Constitucional, excesos reglamentarios *ultra vires*, colisiones de competencias exclusivas e inaplicabilidades penales/sancionatorias graves |
| Alta | `P1-alto` | **81** | Contradicciones aritméticas/normativas directas entre leyes vigentes, desfases reglamentarios post-reforma, defectos estructurales de tablas y remisiones rotas con impacto directo en tributos, plazos, sanciones o derechos |
| Media | `P2-medio` | **68** | Deriva semántica en citas vigentes y remisiones rotas a normas derogadas/renumeradas de impacto procedimental o supletorio |
| Baja | `P3-bajo` | **12** | Rezagos monetarios menores (sucres/SMV), discrepancias literales letras-vs-cifras y errores técnicos acotados |
| **Total** | | **187** | **100 % trazables en `lean/` y `informes/`** |

## Estructura del repositorio

- `leyes/<slug>.md` — **420 leyes vigentes** en Markdown limpio, legible para juristas y optimizado para `git diff`.
- `corpus/normas.jsonl` y `corpus/articulos/*.jsonl` — Corpus canónico JSONL determinista con huellas SHA-256.
- `reglamentos/catalogo.jsonl` y `reglamentos/articulos/*.jsonl` — **16 reglamentos generales vigentes**.
- `informes/` — **24 informes técnicos completos** (`informes/informe-maestro-420-leyes.md`, `informes/fase6d-auditoria-ro.md`, `informes/fase7a-piramide-instituciones-constitucion.md` y reportes por bloque/área).
- `lean/` — Formalización completa en **Lean 4.36.0** (`LeyesEc.Jerarquia`, `LeyesEc.Instituciones`, `LeyesEc.Fase7.Constitucion100`, `lean/LeyesEc/`, `lean/pruebas/`, `lean/resultados/`, `lean/datos/`).
- `reglas/` — Representación intermedia (IR) de reglas normativas extraídas.
- `fuentes/` — `instituciones_estado.json` (197 instituciones del Estado Art. 225 CRE), `registro_fuentes.json` (28 orígenes oficiales Peldaños 1–8), `manifiesto_oficial.json`, `manifiesto-oficiales.jsonl` y `sentencias/*.yaml` (41 sentencias CCE).
- `scripts/` — Validación global, consulta rápida, monitor del Registro Oficial y verificador independiente de fuentes oficiales.

## Guía rápida para juristas y desarrolladores

### 1. Consultar leyes y artículos sin dependencias externas

```bash
python3 scripts/consultar_ley.py "prescripción" --norma codigo-tributario
python3 scripts/verificar_corpus.py
python3 scripts/actualizar_ro.py
```

### 2. Reproducir la verificación formal completa (Corpus + Z3 + Lean 4)

Requisitos: Python 3.12+, `z3-solver` (`pip install z3-solver`), `poppler-utils` (`pdftotext`) y Lean 4.36.0 vía `elan`.

```bash
# Validación estándar (integridad SHA-256, higiene, manifiesto, Z3 187/187, tests Python -O y Lean 4 Fase 6)
bash scripts/validar.sh

# Validación rápida sin compilar Lean
bash scripts/validar.sh --sin-build

# Compilación total de todo el árbol Lean (420 leyes + 401 pruebas sembradas)
bash scripts/validar.sh --completo
```

### 3. Verificar hallazgos contra PDFs oficiales del Registro Oficial

`scripts/verificar_fuentes_oficiales.py` descarga por defecto los PDFs oficiales 100 % limpios desde el espejo público inmutable por SHA-256 en Cloudflare R2 (`https://fuentes.intelemi.com/leyes-ec/sha256/<sha256>.pdf`) — o directamente desde las URLs institucionales del Ecuador (`.gob.ec`/`.fin.ec`) mediante `--fuente oficial` —, verifica su huella SHA-256 exacta, comprueba `0` marcas comerciales y re-ejecuta el contraste verbatim (`>= 70 %` en *shingles* de 6 palabras) contra `corpus/` y `reglamentos/`:

```bash
# Verificar un hallazgo usando el espejo público inmutable R2 por defecto (https://fuentes.intelemi.com/leyes-ec)
python3 -O scripts/verificar_fuentes_oficiales.py --hallazgo R03 --cache-dir .cache-pdfs

# Verificar descargando directamente desde portales oficiales del Ecuador (.gob.ec/.fin.ec)
python3 -O scripts/verificar_fuentes_oficiales.py --fuente oficial --hallazgo R03 --cache-dir .cache-pdfs

# Usar un mirror alternativo compatible por SHA-256 (<URL_BASE>/sha256/<sha256>.pdf)
python3 -O scripts/verificar_fuentes_oficiales.py --mirror-url https://fuentes.intelemi.com/leyes-ec --hallazgo R03

# Contrastar localmente un facsímil del Registro Oficial para cualquiera de los 123 issues pendientes
python3 -O scripts/verificar_fuentes_oficiales.py --pdf-local ./ro-facsimil.pdf --hallazgo R01
```

## Cómo contribuir

1. **Aportar un cotejo primario del Registro Oficial** (Milestone *Cotejo primario Registro Oficial*): elija un issue etiquetado `requiere-cotejo-ro` (o `buen-primer-issue`), ejecute `verificar_fuentes_oficiales.py --pdf-local <archivo.pdf> --hallazgo <ID>` sobre el facsímil oficial y reporte el resultado con la plantilla *Cotejo primario del Registro Oficial*.
2. **Reportar una reforma reciente del Registro Oficial**: use la plantilla *Reforma del Registro Oficial* adjuntando número, suplemento, fecha y enlace oficial `.gob.ec`.
3. **Reportar un posible nuevo hallazgo normativo**: use la plantilla *Posible hallazgo normativo*.

Consulte [CONTRIBUTING.md](CONTRIBUTING.md) para las reglas estrictas de fuentes oficiales (prohibido copiar textos de plataformas comerciales privadas).

## Licencias

- **Código fuente, formalización Lean 4, scripts e informes:** Licencia **Apache 2.0** (ver [LICENSE](LICENSE) y [NOTICE](NOTICE)).
- **Textos normativos oficiales (`leyes/`, `corpus/`, `reglamentos/`):** **CC0 1.0 Universal — Dominio Público** (ver [LICENSE-DATA](LICENSE-DATA)).
