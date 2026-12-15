import LeyesEc.Fase7.ConstitucionMotores

open LeyesEc.Fase7.Constitucion

theorem falso_detencion_25h_valida :
    cumplePlazoDetencionFlagranteArt77 25 = true := by
  decide +kernel
