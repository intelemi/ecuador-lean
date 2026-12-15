import LeyesEc.Finanzas.ContratacionSERCOP

-- Prueba sembrada negativa: un contrato complementario ordinario de 8,00001 % viola Art. 101 LOSNCP (8 %).
example : LeyesEc.Finanzas.ContratacionSERCOP.cumpleTechoComplementarioArt101 10000000 800001 .complementarioOrdinario8Pct = true := by
  decide +kernel
