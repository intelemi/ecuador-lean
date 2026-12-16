import LeyesEc.Fase7D.OrdenanzasGADs

open LeyesEc.Fase7D.OrdenanzasGADs

theorem falso_gad_crea_impuesto :
    ordenanzaGADCompatibleCRE .municipalOMetropolitano .impuestoNuevo true = true := by
  decide
