import LeyesEc.Instituciones

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

theorem falso_extinta_emite_norma :
    (match buscarInstitucion "extinta-congreso-nacional" with
      | some ext => emisionInstitucionalValida ext .leyOrdinaria .planificacionNacional .ninguna true
      | none => false) = true := by
  decide +kernel
