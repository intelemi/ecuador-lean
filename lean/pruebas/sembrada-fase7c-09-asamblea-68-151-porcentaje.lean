import LeyesEc.Operacion.Ciudadania

-- Prueba sembrada negativa: 68/151 mujeres NO es 43,71 % (4371 bps); es 45,03 % (4503 bps).
example : LeyesEc.Operacion.Ciudadania.porcentajeBps 68 151 = 4371 := by
  decide +kernel
