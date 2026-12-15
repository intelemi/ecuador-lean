import LeyesEc.Operacion.TransparenciaLOSEP

-- Prueba sembrada negativa: ninguna matriz LOTAIP con PII puede ser aceptada.
example : LeyesEc.Operacion.TransparenciaLOSEP.evaluarCumplimientoLOTAIP
    { institucionId := "gad-municipal-santo-domingo", anio := 2026, mes := 11,
      tieneOrganigrama := true, tieneBaseLegal := true, tieneDirectorioInstitucional := true,
      tieneDistributivoSalarialSinPII := true, tienePresupuesto := true,
      tieneContratos := true, tieneViaticos := true,
      enlacesRotosHTTP404 := 0, accesibleAbiertamente := true, contienePII := true } = .cumpleIntegralmente := by
  decide +kernel
