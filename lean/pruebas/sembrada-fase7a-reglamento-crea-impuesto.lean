import LeyesEc.Jerarquia

open LeyesEc.Jerarquia

theorem falso_reglamento_crea_impuesto :
    cumpleReservaLey .reglamentoGeneral .creacionModificacionImpuestos true = true := by
  decide +kernel
