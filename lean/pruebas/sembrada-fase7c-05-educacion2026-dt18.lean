import LeyesEc.Finanzas.Presupuesto

-- Prueba sembrada negativa: Educación 2026 (5,271 % PIB) NO alcanza el piso DT 18 CRE (6 % PIB).
example : LeyesEc.Finanzas.Presupuesto.cumplePisoSocialPIB 732927289419 13904664000000 LeyesEc.Finanzas.Presupuesto.pisoEducacionDT18Bps = true := by
  decide +kernel
