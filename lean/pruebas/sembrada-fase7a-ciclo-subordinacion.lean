import LeyesEc.Instituciones

open LeyesEc.Instituciones

theorem falso_ciclo_subordinacion_aciclico :
    cadenaSubgrafoAciclica [("a", "b"), ("b", "a")] 16 [] "a" = true := by
  decide +kernel
