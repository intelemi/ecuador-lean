import LeyesEc.Operacion.TransparenciaLOSEP

-- Prueba sembrada negativa: EP-CONST NJS5 (USD 3.418,00) NO es conforme con techo MDT-2024-039 (USD 3.247,00).
example : LeyesEc.Operacion.TransparenciaLOSEP.auditarPlazaNJS 5 341800 = .conformeEscala := by
  decide +kernel
