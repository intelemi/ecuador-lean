import LeyesEc.Fase7.ConstitucionMotores

open LeyesEc.Fase7.Constitucion

theorem falso_excepcion_61d_valida :
    estadoExcepcionValidoArt166 61 0 24 true = true := by
  decide +kernel
