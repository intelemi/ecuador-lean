import LeyesEc.Estado.PilotoSantoDomingo

-- Prueba sembrada negativa: el GAD Provincial NO tiene competencia exclusiva de uso de suelo (Art. 264 CRE).
example : LeyesEc.Estado.PilotoSantoDomingo.competenteUsoSueloSD .gadProvincialSD .santoDomingo2301 = true := by
  decide +kernel
