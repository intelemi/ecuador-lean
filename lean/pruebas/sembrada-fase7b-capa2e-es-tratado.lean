import LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

open LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

theorem falso_capa2e_contiene_tratado :
    catalogoCapaInterpretativa2E.any (fun p => p.esTratadoPeldano2) = true := by
  decide
