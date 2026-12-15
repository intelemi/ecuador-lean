import LeyesEc.Instituciones

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

theorem falso_ministerio_invade_gad :
    (match buscarInstitucion "ministerio-infraestructura-tecnologia" with
      | some min => emisionInstitucionalValida min .acuerdoMinisterial .usoSueloTransitoAguaCantonal .ninguna true
      | none => false) = true := by
  decide +kernel
