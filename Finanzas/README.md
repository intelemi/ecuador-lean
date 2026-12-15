# Pilar 3 — `Finanzas/` (COPLAFIP / PGE / COOTAD-MEF y Contratación Pública LOSNCP / SERCOP OCDS)

Pilar fiscal y de contratación pública de **`intelemi/ecuador-lean`** (`0.1.0-dev`). Formaliza las reglas constitucionales y legales de finanzas públicas y compras públicas en **Lean 4.36.0** y **Z3**, manteniendo los datasets operativos masivos **siempre fuera de `.lean`**, bajo `datos/finanzas/`.

## Especificaciones formales base (`lean/LeyesEc/Finanzas.lean`)

- **Regla fiscal constitucional (Art. 286 CRE / COPLAFIP):** los egresos permanentes deben financiarse con ingresos permanentes (salvo las excepciones constitucionales tasadas de salud, educación y justicia).
- **Asignaciones a GADs (Art. 271 CRE / COOTAD Art. 192):** piso mínimo constitucional `>= 15 %` de ingresos permanentes + `>= 5 %` de ingresos no permanentes del Presupuesto General del Estado.
- **Contratación pública (LOSNCP / SERCOP OCDS):** validación formal de umbrales de procedimiento, prohibición de fraccionamiento artificial del objeto contractual y límites de contratación por entidad contratante.

## Separación estricta de datos

- Las especificaciones, invariantes y teoremas viven en `lean/LeyesEc/Finanzas.lean` (y submódulos de Fase 7C).
- Los datasets operativos reales (MEF PGE/COOTAD, SERCOP OCDS) viven exclusivamente en `datos/finanzas/` y se verifican mediante pipelines Z3/Python enlazados al contrato formal de Lean 4, sin incrustar tablas masivas en `.lean`.
