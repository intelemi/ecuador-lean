import LeyesEc.Fase7D.NormativaSecundaria

open LeyesEc.Fase7D.NormativaSecundaria

theorem falso_sercop_infima_supera_10000 :
    resolucionSERCOPCompatibleLOSNCP ⟨1000100⟩ ⟨800⟩ ⟨1500⟩ = true := by
  decide
