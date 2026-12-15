import LeyesEc.Instituciones

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

theorem falso_pge_emite_sentencia_cc :
    (match buscarInstitucion "procuraduria-general-estado" with
      | some pge => emisionInstitucionalValida pge .sentenciaCC .controlConstitucional .ninguna true
      | none => false) = true := by
  decide +kernel
