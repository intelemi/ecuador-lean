import LeyesEc.Fase7.Hallazgos7A

open LeyesEc.Fase7.Hallazgos

theorem falso_cn7_01_sin_remision_rota :
    esHallazgoCN7_01 5 5 = true := by
  decide +kernel
