import LeyesEc.Finanzas.Presupuesto

-- Prueba sembrada negativa: PGE 2026 (IP < GP por USD 1.802,29 M) NO cumple regla estricta Art. 286 CRE.
example : LeyesEc.Finanzas.Presupuesto.cumpleReglaOroArt286 2167991170987 2348220410707 .ninguna 0 = true := by
  decide +kernel
