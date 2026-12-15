# `datos/` — Capa Externa de Datasets Operativos Oficiales (fuera de `.lean`)

En **`intelemi/ecuador-lean`**, las especificaciones jurídicas, reglas y teoremas viven en `lean/LeyesEc/` (Lean 4.36.0), mientras que los **datasets operativos masivos** cosechados de fuentes oficiales del Ecuador viven estrictamente fuera de `.lean`, organizados por pilar:

- `datos/estado/` — Catálogo del Sector Público, DPA INEC (24 Prefecturas, 221 Municipios, parroquias) y piloto vertical Santo Domingo.
- `datos/finanzas/` — Ejecución presupuestaria MEF (PGE/COOTAD) y registros abiertos SERCOP OCDS.
- `datos/operacion/` — Matrices LOTAIP/LOSEP anonimizadas (estrictamente **0 PII**) y parámetros vigentes IESS/SRI/CNE.

## Reglas invariables de `datos/`

1. **Exclusivamente fuentes oficiales** (`.gob.ec`, `.fin.ec`, `.edu.ec`, `.mil.ec` y organismos internacionales oficiales).
2. **0 PII:** prohibido incluir nombres propios de servidores públicos, cédulas, correos personales o direcciones domiciliarias.
3. **0 archivos `.lean` masivos:** las tablas operativas se validan con Z3/Python contra los contratos formales demostrados en `lean/LeyesEc/Finanzas.lean`, `Operacion.lean` y `Estado.lean`.
