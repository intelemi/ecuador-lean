import LeyesEc.Fase7B.NivelA.COPLAFIP

open LeyesEc.Fase7B.NivelA.COPLAFIP

theorem falso_compromiso_sin_certificacion_valido :
    compromisoPresupuestarioValidoArt115 0 100 1000 = true := by
  decide
