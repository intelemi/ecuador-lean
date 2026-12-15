# Pilar 3 — `Finanzas/` (Presupuesto MEF/COPLAFIP/COOTAD + Contratación SERCOP OCDS)

Formalización en **Lean 4.36.0** + **Z3 5.5.0** (aritmética entera exacta en centavos y puntos básicos, sin punto flotante) de las reglas fiscales y de contratación pública del Ecuador:

- **Especificaciones Lean 4 (`lean/LeyesEc/Finanzas/`):**
  - `LeyesEc.Finanzas.Presupuesto`: Regla de Oro Art. 286 CRE / COPLAFIP Art. 177-innum-2 (ex-Art. 81), techo de deuda pública COPLAFIP Art. 177-innum-3 y DT 26.ª (`40 %` estructural, `45 %` convergencia 2030, `57 %` hasta 2025), pisos sociales DT 18 Educación (`≥ 6 % PIB`) y DT 22 Salud (`≥ 4 % PIB`), y fórmula matemática del Modelo de Equidad Territorial COOTAD Arts. 192–198 (`21 % + 10 %`, reparto `27 % / 67 % / 6 %` y los 7 criterios del Monto B).
  - `LeyesEc.Finanzas.ContratacionSERCOP`: reforma integral LOSNCP (`R.O. 140 4S`, `07-10-2025`, techo fijo `USD 10.000` en Arts. 47/48/50) y régimen histórico por coeficientes PIE, prohibición de subdivisión/fraccionamiento (DG Tercera y Art. 50 LOSNCP) robusta en grupos mixtos, topes de contratos complementarios Art. 101 LOSNCP (`8 %` / `15 %`; `35 %` histórico pre-2017) y auditores de trazabilidad OCDS y competencia SIE.
- **Snapshots oficiales reales fuera de `.lean` (`datos/finanzas/`):**
  - `pge_mef_snapshot.json` (Proformas PGE 2026 y 2027 CAIF + Deuda julio 2026).
  - `cootad_met_snapshot.json` (MET `USD 3.857,34 M` oct. 2026 + entidad piloto Santo Domingo).
  - `sercop_pie_umbrales_losncp.json` (PIE 2025 `USD 36.063,02 M` y PIE 2026 `USD 46.255,57 M`).
  - `sercop_ocds_muestra_nacional.json` (universo 2026 `124.584` procesos por `USD 5.023,61 M`).
  - `sercop_ocds_santo_domingo.json` (`1.694` procesos de `48` entidades de Provincia `23` por `USD 40,03 M`).
- **Hallazgos reales certificados:** `G7C_02` (`P0-critico`, déficit permanente Art. 286 CRE 2026/2027), `G7C_03` (`P1-alto`, deuda `49,852 % PIB` > `40 %` y Educación `5,271 %` < `6 %`), `G7C_04` (`P1-alto`, vacíos OCDS `0` ínfimas / `0` `amendments` y `16,10 %` SIE nacional / `10,86 %` SD con oferente único).
