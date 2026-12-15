import LeyesEc.Fase7B.NivelA.COIP

open LeyesEc.Fase7B.NivelA.COIP

theorem falso_pp_pena_alta_no_caduca_mes_12 :
    prisionPreventivaCaducadaArt541 ⟨10⟩ ⟨12⟩ false false = false := by
  decide
