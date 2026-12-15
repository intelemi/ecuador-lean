import LeyesEc.Fase7B.Peldano2.DdhhBloque2B

open LeyesEc.Fase7B.Peldano2.DdhhBloque2B

theorem falso_cre_vence_ddhh_mas_favorable :
    resolverConflictoBloqueDDHH
      ⟨"CRE", false, .constitucion, 5, false⟩
      ⟨"CADH", true, .tratadoConvenioInternacional, 9, false⟩ = .prevaleceConstitucion := by
  decide
