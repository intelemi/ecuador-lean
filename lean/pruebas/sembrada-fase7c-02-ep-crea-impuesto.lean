import LeyesEc.Estado.PilotoSantoDomingo

-- Prueba sembrada negativa: una Empresa Pública JAMÁS puede crear impuestos (Art. 301 CRE / LOEP).
example : LeyesEc.Estado.PilotoSantoDomingo.actoServicioPublicoValidoSD .epEpmapaSD .aguaPotableYSaneamiento .creacionImpuesto = true := by
  decide +kernel
