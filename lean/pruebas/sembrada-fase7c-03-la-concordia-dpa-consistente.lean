import LeyesEc.Estado.GrafoEstatal

-- Prueba sembrada negativa: La Concordia 08/0808 vs 23/2302 NO es consistente entre MEF e INEC.
example : LeyesEc.Estado.GrafoEstatal.dpaConsistenteMEFvsINEC
    { entidadIdMEF := "122-795-0", ruc := "0860040700001", provinciaMEF := 8, cantonMEF := 808, provinciaINEC := 23, cantonINEC := 2302 } = true := by
  decide +kernel
