# `datos/` — Capa Externa de Datasets Operativos Oficiales (fuera de `.lean`)

En **`intelemi/ecuador-lean`**, las especificaciones jurídicas, reglas y teoremas viven en `lean/LeyesEc/` (Lean 4.36.0), mientras que los **12 snapshots oficiales bitemporales** (`8.058.963` bytes, `100 %` verificados por SHA-256 en `datos/manifiesto_datos.json` mediante `scripts/verificar_datos_gobierno.py`) viven estrictamente fuera de `.lean`, organizados por pilar:

- `datos/estado/` — `catalogo_sector_publico.json` (`3.140` entidades MEF eSIGEF + `557` API GOB.EC), `dpa_inec.json` (`24` provincias, `223` cantones, `1.051` parroquias) y `piloto_santo_domingo.json` (`52` entidades activas Provincia `23`).
- `datos/finanzas/` — `pge_mef_snapshot.json` (Proformas 2026/2027 + Deuda julio 2026), `cootad_met_snapshot.json` (`USD 3.857,34 M`), `sercop_pie_umbrales_losncp.json`, `sercop_ocds_muestra_nacional.json` (`124.584` procesos 2026) y `sercop_ocds_santo_domingo.json` (`1.694` procesos Provincia `23`).
- `datos/operacion/` — `escala_salarial_mdt.json`, `lotaip_santo_domingo.json`, `lotaip_entidades_nacionales.json` (`4.038` plazas reales anonimizadas, **0 PII**) y `parametros_ciudadania.json` (SRI 2025/2026, IESS, CNE `151` escaños).

## Reglas invariables verificadas automáticamente en CI (`scripts/verificar_datos_gobierno.py`)

1. **Exclusivamente fuentes oficiales** (`.gob.ec`, `.fin.ec`, `.edu.ec`, `.mil.ec` y espejo oficial OCP #110).
2. **0 PII certificado:** `0` cédulas ecuatorianas módulo-10, `0` RUCs de persona natural, `0` correos personales, `0` claves PII.
3. **0 rastros comerciales y 0 rutas internas** en todo `datos/`.
4. **0 archivos `.lean` masivos:** las tablas operativas se validan con Z3 5.5.0 (`scripts/auditar_fase7c_z3.py`) contra los contratos formales demostrados en `LeyesEc.Estado`, `LeyesEc.Finanzas` y `LeyesEc.Operacion`.
