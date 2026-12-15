import LeyesEc.Fase7.ConstitucionMotores

open LeyesEc.Fase7.Constitucion

theorem falso_enmienda_restringe_derechos :
    reformaConstitucionalValidaArt441_444 .enmiendaArt441 false true false true false = true := by
  decide +kernel
