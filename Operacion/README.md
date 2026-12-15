# Pilar 4 — `Operacion/` (Transparencia LOTAIP, LOSEP sin PII y Sistemas Calculables IESS/SRI/CNE/LOEP)

Pilar operativo y de servicios públicos verificables de **`intelemi/ecuador-lean`** (`0.1.0-dev`). Formaliza verificadores auditables de operación estatal sin datos personales (0 PII) y motores calculables ciudadanos en **Lean 4.36.0**.

## Especificaciones formales base (`lean/LeyesEc/Operacion.lean`)

- **Transparencia activa (LOTAIP):** verificación de cumplimiento estructural de matrices obligatorias de transparencia (organigrama, base legal, presupuesto, contratación pública y escalas agregadas) con política estricta de **0 PII**.
- **Escalas remunerativas públicas (Art. 230 CRE / LOSEP):** verificación formal de que ninguna escala remunerativa del sector público supere el techo constitucional de la remuneración mensual unificada del Presidente de la República (sin nombres ni cédulas).
- **Sistemas calculables ciudadanos (IESS / SRI / CNE / LOEP):** contratos base para tasas de aportación IESS, cálculo tributario SRI, reglas electorales CNE y gobernanza LOEP, listos para ampliación en Fase 7C con datasets externos en `datos/operacion/`.
