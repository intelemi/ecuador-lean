import LeyesEc.Finanzas

open LeyesEc.Finanzas

theorem falso_deficit_permanente_art286_valido :
    cumpleReglaFiscalArt286 1000 1200 false = true := by
  decide +kernel
