import LeyesEc.Jerarquia

open LeyesEc.Jerarquia

theorem falso_codigo_ordinario_vence_organico :
    tipoPrevaleceAbstracto .codigoOrdinario .codigoOrganico = true := by
  decide +kernel
