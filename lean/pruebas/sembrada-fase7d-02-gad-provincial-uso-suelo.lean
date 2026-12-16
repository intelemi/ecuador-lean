import LeyesEc.Fase7D.OrdenanzasGADs

open LeyesEc.Fase7D.OrdenanzasGADs

theorem falso_gad_provincial_regula_suelo_urbano :
    ordenanzaGADCompatibleCRE .provincial .usoYGestionSueloUrbano true = true := by
  decide
