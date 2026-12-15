import LeyesEc.Operacion

open LeyesEc.Operacion

theorem falso_lotaip_con_pii_valido :
    cumpleTransparenciaLOTAIP {
      institucionId := "gad-municipal-santo-domingo",
      tieneOrganigrama := true,
      tieneBaseLegal := true,
      tienePresupuesto := true,
      tieneContratacion := true,
      tieneEscalaSinPII := true,
      contienePII := true
    } = true := by
  decide +kernel
