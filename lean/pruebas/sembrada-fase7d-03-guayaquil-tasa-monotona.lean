import LeyesEc.Fase7D.OrdenanzasGADs

open LeyesEc.Fase7D.OrdenanzasGADs

theorem falso_guayaquil_tasa_monotona_umbral_5pct :
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor ≤
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor := by
  decide
